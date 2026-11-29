import SceneKit
import UIKit

/// Soft HT SoftTrailerBallBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailerBallBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFUXBlooms(on: root)
        addFUXStems(on: root)
        addFUXLeaves(on: root)
        addFUXBees(on: root)
        addFUXDew(on: root)
        addFUXGrass(on: root)
        addFUXButterfly(on: root)
        addFUXStone(on: root)
        addFUXSoil(on: root)
        addFUXCloth(on: root)
        addFUXBase(on: root)
        addFUXShadow(on: root)
        polishSoftTrailerBallBarnMossCrestMaterials(on: root)
    }

    private static func addFUXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFUXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailerBallBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUXStems(on root: SCNNode) {
        if root.childNode(withName: "htFUXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailerBallBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFUXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailerBallBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFUXBees(on root: SCNNode) {
        if root.childNode(withName: "htFUXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailerBallBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUXDew(on root: SCNNode) {
        if root.childNode(withName: "htFUXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailerBallBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFUXGrass(on root: SCNNode) {
        if root.childNode(withName: "htFUXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailerBallBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFUXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFUXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailerBallBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUXStone(on root: SCNNode) {
        if root.childNode(withName: "htFUXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailerBallBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUXSoil(on root: SCNNode) {
        if root.childNode(withName: "htFUXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTrailerBallBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUXCloth(on root: SCNNode) {
        if root.childNode(withName: "htFUXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTrailerBallBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUXBase(on root: SCNNode) {
        if root.childNode(withName: "htFUXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTrailerBallBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUXShadow(on root: SCNNode) {
        if root.childNode(withName: "htFUXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTrailerBallBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailerBallBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
