import SceneKit
import UIKit

/// Soft HT SoftThreadHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJZFBlooms(on: root)
        addJZFStems(on: root)
        addJZFLeaves(on: root)
        addJZFBees(on: root)
        addJZFDew(on: root)
        addJZFGrass(on: root)
        addJZFButterfly(on: root)
        addJZFStone(on: root)
        addJZFSoil(on: root)
        addJZFCloth(on: root)
        addJZFBase(on: root)
        addJZFShadow(on: root)
        polishSoftThreadHangerMossCrestMaterials(on: root)
    }

    private static func addJZFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJZFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZFStems(on root: SCNNode) {
        if root.childNode(withName: "htJZFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJZFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJZFBees(on root: SCNNode) {
        if root.childNode(withName: "htJZFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZFDew(on root: SCNNode) {
        if root.childNode(withName: "htJZFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJZFGrass(on root: SCNNode) {
        if root.childNode(withName: "htJZFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJZFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJZFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZFStone(on root: SCNNode) {
        if root.childNode(withName: "htJZFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZFSoil(on root: SCNNode) {
        if root.childNode(withName: "htJZFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThreadHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZFCloth(on root: SCNNode) {
        if root.childNode(withName: "htJZFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThreadHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZFBase(on root: SCNNode) {
        if root.childNode(withName: "htJZFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThreadHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZFShadow(on root: SCNNode) {
        if root.childNode(withName: "htJZFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThreadHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
