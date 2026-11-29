import SceneKit
import UIKit

/// Soft HT SoftPastureWireBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPastureWireBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGZFBlooms(on: root)
        addGZFStems(on: root)
        addGZFLeaves(on: root)
        addGZFBees(on: root)
        addGZFDew(on: root)
        addGZFGrass(on: root)
        addGZFButterfly(on: root)
        addGZFStone(on: root)
        addGZFSoil(on: root)
        addGZFCloth(on: root)
        addGZFBase(on: root)
        addGZFShadow(on: root)
        polishSoftPastureWireBarnMossCrestMaterials(on: root)
    }

    private static func addGZFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGZFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softPastureWireBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZFStems(on root: SCNNode) {
        if root.childNode(withName: "htGZFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softPastureWireBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGZFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softPastureWireBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGZFBees(on root: SCNNode) {
        if root.childNode(withName: "htGZFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softPastureWireBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZFDew(on root: SCNNode) {
        if root.childNode(withName: "htGZFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softPastureWireBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGZFGrass(on root: SCNNode) {
        if root.childNode(withName: "htGZFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softPastureWireBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGZFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGZFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softPastureWireBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZFStone(on root: SCNNode) {
        if root.childNode(withName: "htGZFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softPastureWireBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZFSoil(on root: SCNNode) {
        if root.childNode(withName: "htGZFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPastureWireBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZFCloth(on root: SCNNode) {
        if root.childNode(withName: "htGZFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPastureWireBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZFBase(on root: SCNNode) {
        if root.childNode(withName: "htGZFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPastureWireBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZFShadow(on root: SCNNode) {
        if root.childNode(withName: "htGZFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPastureWireBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPastureWireBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
