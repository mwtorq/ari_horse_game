import SceneKit
import UIKit

/// Soft HT SoftRugosaRoseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRugosaRoseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAOFBlooms(on: root)
        addAOFStems(on: root)
        addAOFLeaves(on: root)
        addAOFBees(on: root)
        addAOFDew(on: root)
        addAOFGrass(on: root)
        addAOFButterfly(on: root)
        addAOFStone(on: root)
        addAOFSoil(on: root)
        addAOFCloth(on: root)
        addAOFBase(on: root)
        addAOFShadow(on: root)
        polishSoftRugosaRoseMossCrestMaterials(on: root)
    }

    private static func addAOFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAOFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOFBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRugosaRoseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOFStems(on root: SCNNode) {
        if root.childNode(withName: "htAOFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOFStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRugosaRoseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAOFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOFLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRugosaRoseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAOFBees(on root: SCNNode) {
        if root.childNode(withName: "htAOFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOFBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRugosaRoseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOFDew(on root: SCNNode) {
        if root.childNode(withName: "htAOFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOFDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRugosaRoseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAOFGrass(on root: SCNNode) {
        if root.childNode(withName: "htAOFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOFGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRugosaRoseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAOFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAOFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOFButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRugosaRoseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOFStone(on root: SCNNode) {
        if root.childNode(withName: "htAOFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOFStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRugosaRoseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOFSoil(on root: SCNNode) {
        if root.childNode(withName: "htAOFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOFSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRugosaRoseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOFCloth(on root: SCNNode) {
        if root.childNode(withName: "htAOFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOFCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRugosaRoseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOFBase(on root: SCNNode) {
        if root.childNode(withName: "htAOFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOFBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRugosaRoseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOFShadow(on root: SCNNode) {
        if root.childNode(withName: "htAOFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOFShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRugosaRoseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRugosaRoseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
