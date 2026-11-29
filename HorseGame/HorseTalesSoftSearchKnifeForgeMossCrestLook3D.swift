import SceneKit
import UIKit

/// Soft HT SoftSearchKnifeForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSearchKnifeForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEZFBlooms(on: root)
        addEZFStems(on: root)
        addEZFLeaves(on: root)
        addEZFBees(on: root)
        addEZFDew(on: root)
        addEZFGrass(on: root)
        addEZFButterfly(on: root)
        addEZFStone(on: root)
        addEZFSoil(on: root)
        addEZFCloth(on: root)
        addEZFBase(on: root)
        addEZFShadow(on: root)
        polishSoftSearchKnifeForgeMossCrestMaterials(on: root)
    }

    private static func addEZFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEZFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSearchKnifeForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZFStems(on root: SCNNode) {
        if root.childNode(withName: "htEZFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSearchKnifeForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEZFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSearchKnifeForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEZFBees(on root: SCNNode) {
        if root.childNode(withName: "htEZFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSearchKnifeForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZFDew(on root: SCNNode) {
        if root.childNode(withName: "htEZFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSearchKnifeForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEZFGrass(on root: SCNNode) {
        if root.childNode(withName: "htEZFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSearchKnifeForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEZFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEZFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSearchKnifeForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZFStone(on root: SCNNode) {
        if root.childNode(withName: "htEZFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSearchKnifeForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZFSoil(on root: SCNNode) {
        if root.childNode(withName: "htEZFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSearchKnifeForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZFCloth(on root: SCNNode) {
        if root.childNode(withName: "htEZFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSearchKnifeForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZFBase(on root: SCNNode) {
        if root.childNode(withName: "htEZFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSearchKnifeForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZFShadow(on root: SCNNode) {
        if root.childNode(withName: "htEZFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSearchKnifeForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSearchKnifeForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
