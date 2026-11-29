import SceneKit
import UIKit

/// Soft HT SoftForgeBlowerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftForgeBlowerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCDMBlooms(on: root)
        addCDMStems(on: root)
        addCDMLeaves(on: root)
        addCDMBees(on: root)
        addCDMDew(on: root)
        addCDMGrass(on: root)
        addCDMButterfly(on: root)
        addCDMStone(on: root)
        addCDMSoil(on: root)
        addCDMCloth(on: root)
        addCDMBase(on: root)
        addCDMShadow(on: root)
        polishSoftForgeBlowerMossCrestMaterials(on: root)
    }

    private static func addCDMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCDMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softForgeBlowerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDMStems(on root: SCNNode) {
        if root.childNode(withName: "htCDMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softForgeBlowerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCDMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softForgeBlowerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCDMBees(on root: SCNNode) {
        if root.childNode(withName: "htCDMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softForgeBlowerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDMDew(on root: SCNNode) {
        if root.childNode(withName: "htCDMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softForgeBlowerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCDMGrass(on root: SCNNode) {
        if root.childNode(withName: "htCDMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softForgeBlowerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCDMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCDMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softForgeBlowerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDMStone(on root: SCNNode) {
        if root.childNode(withName: "htCDMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softForgeBlowerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDMSoil(on root: SCNNode) {
        if root.childNode(withName: "htCDMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softForgeBlowerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDMCloth(on root: SCNNode) {
        if root.childNode(withName: "htCDMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softForgeBlowerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDMBase(on root: SCNNode) {
        if root.childNode(withName: "htCDMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softForgeBlowerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDMShadow(on root: SCNNode) {
        if root.childNode(withName: "htCDMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softForgeBlowerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftForgeBlowerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
