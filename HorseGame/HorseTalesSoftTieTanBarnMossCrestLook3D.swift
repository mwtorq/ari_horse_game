import SceneKit
import UIKit

/// Soft HT SoftTieTanBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTieTanBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIMFBlooms(on: root)
        addIMFStems(on: root)
        addIMFLeaves(on: root)
        addIMFBees(on: root)
        addIMFDew(on: root)
        addIMFGrass(on: root)
        addIMFButterfly(on: root)
        addIMFStone(on: root)
        addIMFSoil(on: root)
        addIMFCloth(on: root)
        addIMFBase(on: root)
        addIMFShadow(on: root)
        polishSoftTieTanBarnMossCrestMaterials(on: root)
    }

    private static func addIMFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIMFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTieTanBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMFStems(on root: SCNNode) {
        if root.childNode(withName: "htIMFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTieTanBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIMFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTieTanBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIMFBees(on root: SCNNode) {
        if root.childNode(withName: "htIMFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTieTanBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMFDew(on root: SCNNode) {
        if root.childNode(withName: "htIMFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTieTanBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIMFGrass(on root: SCNNode) {
        if root.childNode(withName: "htIMFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTieTanBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIMFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIMFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTieTanBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMFStone(on root: SCNNode) {
        if root.childNode(withName: "htIMFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTieTanBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMFSoil(on root: SCNNode) {
        if root.childNode(withName: "htIMFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTieTanBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMFCloth(on root: SCNNode) {
        if root.childNode(withName: "htIMFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTieTanBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMFBase(on root: SCNNode) {
        if root.childNode(withName: "htIMFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTieTanBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMFShadow(on root: SCNNode) {
        if root.childNode(withName: "htIMFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTieTanBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTieTanBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
