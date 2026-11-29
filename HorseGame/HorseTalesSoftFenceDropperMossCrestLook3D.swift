import SceneKit
import UIKit

/// Soft HT SoftFenceDropperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceDropperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGWFBlooms(on: root)
        addGWFStems(on: root)
        addGWFLeaves(on: root)
        addGWFBees(on: root)
        addGWFDew(on: root)
        addGWFGrass(on: root)
        addGWFButterfly(on: root)
        addGWFStone(on: root)
        addGWFSoil(on: root)
        addGWFCloth(on: root)
        addGWFBase(on: root)
        addGWFShadow(on: root)
        polishSoftFenceDropperMossCrestMaterials(on: root)
    }

    private static func addGWFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGWFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceDropperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWFStems(on root: SCNNode) {
        if root.childNode(withName: "htGWFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceDropperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGWFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceDropperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGWFBees(on root: SCNNode) {
        if root.childNode(withName: "htGWFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceDropperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWFDew(on root: SCNNode) {
        if root.childNode(withName: "htGWFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceDropperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGWFGrass(on root: SCNNode) {
        if root.childNode(withName: "htGWFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceDropperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGWFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGWFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceDropperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWFStone(on root: SCNNode) {
        if root.childNode(withName: "htGWFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceDropperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWFSoil(on root: SCNNode) {
        if root.childNode(withName: "htGWFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenceDropperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWFCloth(on root: SCNNode) {
        if root.childNode(withName: "htGWFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenceDropperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWFBase(on root: SCNNode) {
        if root.childNode(withName: "htGWFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenceDropperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWFShadow(on root: SCNNode) {
        if root.childNode(withName: "htGWFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenceDropperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceDropperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
