import SceneKit
import UIKit

/// Soft HT SoftReachClevisMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReachClevisMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCBMBlooms(on: root)
        addCBMStems(on: root)
        addCBMLeaves(on: root)
        addCBMBees(on: root)
        addCBMDew(on: root)
        addCBMGrass(on: root)
        addCBMButterfly(on: root)
        addCBMStone(on: root)
        addCBMSoil(on: root)
        addCBMCloth(on: root)
        addCBMBase(on: root)
        addCBMShadow(on: root)
        polishSoftReachClevisMossCrestMaterials(on: root)
    }

    private static func addCBMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCBMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softReachClevisMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBMStems(on root: SCNNode) {
        if root.childNode(withName: "htCBMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softReachClevisMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCBMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softReachClevisMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCBMBees(on root: SCNNode) {
        if root.childNode(withName: "htCBMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softReachClevisMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBMDew(on root: SCNNode) {
        if root.childNode(withName: "htCBMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softReachClevisMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCBMGrass(on root: SCNNode) {
        if root.childNode(withName: "htCBMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softReachClevisMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCBMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCBMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softReachClevisMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBMStone(on root: SCNNode) {
        if root.childNode(withName: "htCBMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softReachClevisMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBMSoil(on root: SCNNode) {
        if root.childNode(withName: "htCBMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softReachClevisMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBMCloth(on root: SCNNode) {
        if root.childNode(withName: "htCBMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softReachClevisMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBMBase(on root: SCNNode) {
        if root.childNode(withName: "htCBMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softReachClevisMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBMShadow(on root: SCNNode) {
        if root.childNode(withName: "htCBMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softReachClevisMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReachClevisMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
