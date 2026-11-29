import SceneKit
import UIKit

/// Soft HT SoftMartingaleShelfMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleShelfMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHYFBlooms(on: root)
        addHYFStems(on: root)
        addHYFLeaves(on: root)
        addHYFBees(on: root)
        addHYFDew(on: root)
        addHYFGrass(on: root)
        addHYFButterfly(on: root)
        addHYFStone(on: root)
        addHYFSoil(on: root)
        addHYFCloth(on: root)
        addHYFBase(on: root)
        addHYFShadow(on: root)
        polishSoftMartingaleShelfMossCrestMaterials(on: root)
    }

    private static func addHYFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHYFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleShelfMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYFStems(on root: SCNNode) {
        if root.childNode(withName: "htHYFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleShelfMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHYFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleShelfMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHYFBees(on root: SCNNode) {
        if root.childNode(withName: "htHYFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleShelfMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYFDew(on root: SCNNode) {
        if root.childNode(withName: "htHYFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleShelfMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHYFGrass(on root: SCNNode) {
        if root.childNode(withName: "htHYFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleShelfMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHYFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHYFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleShelfMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYFStone(on root: SCNNode) {
        if root.childNode(withName: "htHYFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleShelfMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYFSoil(on root: SCNNode) {
        if root.childNode(withName: "htHYFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMartingaleShelfMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYFCloth(on root: SCNNode) {
        if root.childNode(withName: "htHYFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMartingaleShelfMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYFBase(on root: SCNNode) {
        if root.childNode(withName: "htHYFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMartingaleShelfMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYFShadow(on root: SCNNode) {
        if root.childNode(withName: "htHYFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMartingaleShelfMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleShelfMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
