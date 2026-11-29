import SceneKit
import UIKit

/// Soft HT SoftGirthRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHVOBlooms(on: root)
        addHVOStems(on: root)
        addHVOLeaves(on: root)
        addHVOBees(on: root)
        addHVODew(on: root)
        addHVOGrass(on: root)
        addHVOButterfly(on: root)
        addHVOStone(on: root)
        addHVOSoil(on: root)
        addHVOCloth(on: root)
        addHVOBase(on: root)
        addHVOShadow(on: root)
        polishSoftGirthRackMossCrestMaterials(on: root)
    }

    private static func addHVOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHVOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVOStems(on root: SCNNode) {
        if root.childNode(withName: "htHVOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHVOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHVOBees(on root: SCNNode) {
        if root.childNode(withName: "htHVOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVODew(on root: SCNNode) {
        if root.childNode(withName: "htHVODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHVOGrass(on root: SCNNode) {
        if root.childNode(withName: "htHVOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHVOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHVOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVOStone(on root: SCNNode) {
        if root.childNode(withName: "htHVOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVOSoil(on root: SCNNode) {
        if root.childNode(withName: "htHVOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGirthRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVOCloth(on root: SCNNode) {
        if root.childNode(withName: "htHVOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGirthRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVOBase(on root: SCNNode) {
        if root.childNode(withName: "htHVOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGirthRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVOShadow(on root: SCNNode) {
        if root.childNode(withName: "htHVOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGirthRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
