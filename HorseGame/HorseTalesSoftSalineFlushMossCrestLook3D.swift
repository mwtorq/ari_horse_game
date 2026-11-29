import SceneKit
import UIKit

/// Soft HT SoftSalineFlushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSalineFlushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCISBlooms(on: root)
        addCISStems(on: root)
        addCISLeaves(on: root)
        addCISBees(on: root)
        addCISDew(on: root)
        addCISGrass(on: root)
        addCISButterfly(on: root)
        addCISStone(on: root)
        addCISSoil(on: root)
        addCISCloth(on: root)
        addCISBase(on: root)
        addCISShadow(on: root)
        polishSoftSalineFlushMossCrestMaterials(on: root)
    }

    private static func addCISBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCISBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCISBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSalineFlushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCISStems(on root: SCNNode) {
        if root.childNode(withName: "htCISStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCISStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSalineFlushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCISLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCISLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCISLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSalineFlushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCISBees(on root: SCNNode) {
        if root.childNode(withName: "htCISBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCISBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSalineFlushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCISDew(on root: SCNNode) {
        if root.childNode(withName: "htCISDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCISDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSalineFlushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCISGrass(on root: SCNNode) {
        if root.childNode(withName: "htCISGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCISGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSalineFlushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCISButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCISButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCISButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSalineFlushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCISStone(on root: SCNNode) {
        if root.childNode(withName: "htCISStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCISStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSalineFlushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCISSoil(on root: SCNNode) {
        if root.childNode(withName: "htCISSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCISSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSalineFlushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCISCloth(on root: SCNNode) {
        if root.childNode(withName: "htCISCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCISCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSalineFlushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCISBase(on root: SCNNode) {
        if root.childNode(withName: "htCISBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCISBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSalineFlushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCISShadow(on root: SCNNode) {
        if root.childNode(withName: "htCISShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCISShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSalineFlushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSalineFlushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
