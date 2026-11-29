import SceneKit
import UIKit

/// Soft HT SoftGirthShelfMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthShelfMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHVYBlooms(on: root)
        addHVYStems(on: root)
        addHVYLeaves(on: root)
        addHVYBees(on: root)
        addHVYDew(on: root)
        addHVYGrass(on: root)
        addHVYButterfly(on: root)
        addHVYStone(on: root)
        addHVYSoil(on: root)
        addHVYCloth(on: root)
        addHVYBase(on: root)
        addHVYShadow(on: root)
        polishSoftGirthShelfMossCrestMaterials(on: root)
    }

    private static func addHVYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHVYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthShelfMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVYStems(on root: SCNNode) {
        if root.childNode(withName: "htHVYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthShelfMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHVYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthShelfMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHVYBees(on root: SCNNode) {
        if root.childNode(withName: "htHVYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthShelfMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVYDew(on root: SCNNode) {
        if root.childNode(withName: "htHVYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthShelfMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHVYGrass(on root: SCNNode) {
        if root.childNode(withName: "htHVYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthShelfMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHVYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHVYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthShelfMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVYStone(on root: SCNNode) {
        if root.childNode(withName: "htHVYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthShelfMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVYSoil(on root: SCNNode) {
        if root.childNode(withName: "htHVYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGirthShelfMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVYCloth(on root: SCNNode) {
        if root.childNode(withName: "htHVYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGirthShelfMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVYBase(on root: SCNNode) {
        if root.childNode(withName: "htHVYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGirthShelfMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVYShadow(on root: SCNNode) {
        if root.childNode(withName: "htHVYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGirthShelfMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthShelfMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
