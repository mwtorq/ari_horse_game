import SceneKit
import UIKit

/// Soft HT SoftCreekBendMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCreekBendMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYimBlooms(on: root)
        addYimStems(on: root)
        addYimLeaves(on: root)
        addYimBees(on: root)
        addYimDew(on: root)
        addYimGrass(on: root)
        addYimButterfly(on: root)
        addYimStone(on: root)
        addYimSoil(on: root)
        addYimCloth(on: root)
        addYimBase(on: root)
        addYimShadow(on: root)
        polishSoftCreekBendMossCrestMaterials(on: root)
    }

    private static func addYimBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYimBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYimBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCreekBendMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYimStems(on root: SCNNode) {
        if root.childNode(withName: "htYimStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYimStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCreekBendMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYimLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYimLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYimLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCreekBendMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYimBees(on root: SCNNode) {
        if root.childNode(withName: "htYimBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYimBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCreekBendMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYimDew(on root: SCNNode) {
        if root.childNode(withName: "htYimDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYimDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCreekBendMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYimGrass(on root: SCNNode) {
        if root.childNode(withName: "htYimGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYimGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCreekBendMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYimButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYimButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYimButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCreekBendMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYimStone(on root: SCNNode) {
        if root.childNode(withName: "htYimStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYimStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCreekBendMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYimSoil(on root: SCNNode) {
        if root.childNode(withName: "htYimSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYimSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCreekBendMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYimCloth(on root: SCNNode) {
        if root.childNode(withName: "htYimCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYimCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCreekBendMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYimBase(on root: SCNNode) {
        if root.childNode(withName: "htYimBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYimBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCreekBendMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYimShadow(on root: SCNNode) {
        if root.childNode(withName: "htYimShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYimShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCreekBendMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCreekBendMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
