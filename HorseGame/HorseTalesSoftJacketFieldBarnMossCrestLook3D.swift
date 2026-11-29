import SceneKit
import UIKit

/// Soft HT SoftJacketFieldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacketFieldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIISBlooms(on: root)
        addIISStems(on: root)
        addIISLeaves(on: root)
        addIISBees(on: root)
        addIISDew(on: root)
        addIISGrass(on: root)
        addIISButterfly(on: root)
        addIISStone(on: root)
        addIISSoil(on: root)
        addIISCloth(on: root)
        addIISBase(on: root)
        addIISShadow(on: root)
        polishSoftJacketFieldBarnMossCrestMaterials(on: root)
    }

    private static func addIISBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIISBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIISBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacketFieldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIISStems(on root: SCNNode) {
        if root.childNode(withName: "htIISStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIISStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacketFieldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIISLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIISLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIISLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacketFieldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIISBees(on root: SCNNode) {
        if root.childNode(withName: "htIISBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIISBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacketFieldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIISDew(on root: SCNNode) {
        if root.childNode(withName: "htIISDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIISDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacketFieldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIISGrass(on root: SCNNode) {
        if root.childNode(withName: "htIISGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIISGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacketFieldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIISButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIISButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIISButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacketFieldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIISStone(on root: SCNNode) {
        if root.childNode(withName: "htIISStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIISStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacketFieldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIISSoil(on root: SCNNode) {
        if root.childNode(withName: "htIISSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIISSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJacketFieldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIISCloth(on root: SCNNode) {
        if root.childNode(withName: "htIISCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIISCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJacketFieldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIISBase(on root: SCNNode) {
        if root.childNode(withName: "htIISBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIISBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJacketFieldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIISShadow(on root: SCNNode) {
        if root.childNode(withName: "htIISShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIISShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJacketFieldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacketFieldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
