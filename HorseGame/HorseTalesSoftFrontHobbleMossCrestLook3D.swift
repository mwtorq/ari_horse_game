import SceneKit
import UIKit

/// Soft HT SoftFrontHobbleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFrontHobbleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCNMBlooms(on: root)
        addCNMStems(on: root)
        addCNMLeaves(on: root)
        addCNMBees(on: root)
        addCNMDew(on: root)
        addCNMGrass(on: root)
        addCNMButterfly(on: root)
        addCNMStone(on: root)
        addCNMSoil(on: root)
        addCNMCloth(on: root)
        addCNMBase(on: root)
        addCNMShadow(on: root)
        polishSoftFrontHobbleMossCrestMaterials(on: root)
    }

    private static func addCNMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCNMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFrontHobbleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNMStems(on root: SCNNode) {
        if root.childNode(withName: "htCNMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFrontHobbleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCNMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFrontHobbleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCNMBees(on root: SCNNode) {
        if root.childNode(withName: "htCNMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFrontHobbleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNMDew(on root: SCNNode) {
        if root.childNode(withName: "htCNMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFrontHobbleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCNMGrass(on root: SCNNode) {
        if root.childNode(withName: "htCNMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFrontHobbleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCNMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCNMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFrontHobbleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNMStone(on root: SCNNode) {
        if root.childNode(withName: "htCNMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFrontHobbleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNMSoil(on root: SCNNode) {
        if root.childNode(withName: "htCNMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFrontHobbleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNMCloth(on root: SCNNode) {
        if root.childNode(withName: "htCNMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFrontHobbleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNMBase(on root: SCNNode) {
        if root.childNode(withName: "htCNMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFrontHobbleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNMShadow(on root: SCNNode) {
        if root.childNode(withName: "htCNMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFrontHobbleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFrontHobbleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
