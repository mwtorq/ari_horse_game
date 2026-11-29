import SceneKit
import UIKit

/// Soft HT SoftTissueBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTissueBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDZFBlooms(on: root)
        addDZFStems(on: root)
        addDZFLeaves(on: root)
        addDZFBees(on: root)
        addDZFDew(on: root)
        addDZFGrass(on: root)
        addDZFButterfly(on: root)
        addDZFStone(on: root)
        addDZFSoil(on: root)
        addDZFCloth(on: root)
        addDZFBase(on: root)
        addDZFShadow(on: root)
        polishSoftTissueBoxMossCrestMaterials(on: root)
    }

    private static func addDZFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDZFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softTissueBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZFStems(on root: SCNNode) {
        if root.childNode(withName: "htDZFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softTissueBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDZFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softTissueBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDZFBees(on root: SCNNode) {
        if root.childNode(withName: "htDZFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softTissueBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZFDew(on root: SCNNode) {
        if root.childNode(withName: "htDZFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softTissueBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDZFGrass(on root: SCNNode) {
        if root.childNode(withName: "htDZFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softTissueBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDZFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDZFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softTissueBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZFStone(on root: SCNNode) {
        if root.childNode(withName: "htDZFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softTissueBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZFSoil(on root: SCNNode) {
        if root.childNode(withName: "htDZFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTissueBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZFCloth(on root: SCNNode) {
        if root.childNode(withName: "htDZFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTissueBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZFBase(on root: SCNNode) {
        if root.childNode(withName: "htDZFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTissueBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZFShadow(on root: SCNNode) {
        if root.childNode(withName: "htDZFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTissueBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTissueBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
