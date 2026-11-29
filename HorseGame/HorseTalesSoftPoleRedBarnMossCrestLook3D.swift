import SceneKit
import UIKit

/// Soft HT SoftPoleRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPoleRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFNLBlooms(on: root)
        addFNLStems(on: root)
        addFNLLeaves(on: root)
        addFNLBees(on: root)
        addFNLDew(on: root)
        addFNLGrass(on: root)
        addFNLButterfly(on: root)
        addFNLStone(on: root)
        addFNLSoil(on: root)
        addFNLCloth(on: root)
        addFNLBase(on: root)
        addFNLShadow(on: root)
        polishSoftPoleRedBarnMossCrestMaterials(on: root)
    }

    private static func addFNLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFNLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNLBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softPoleRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNLStems(on root: SCNNode) {
        if root.childNode(withName: "htFNLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNLStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softPoleRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFNLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNLLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softPoleRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFNLBees(on root: SCNNode) {
        if root.childNode(withName: "htFNLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNLBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softPoleRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNLDew(on root: SCNNode) {
        if root.childNode(withName: "htFNLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNLDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softPoleRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFNLGrass(on root: SCNNode) {
        if root.childNode(withName: "htFNLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNLGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softPoleRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFNLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFNLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNLButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softPoleRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNLStone(on root: SCNNode) {
        if root.childNode(withName: "htFNLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNLStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softPoleRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNLSoil(on root: SCNNode) {
        if root.childNode(withName: "htFNLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNLSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPoleRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNLCloth(on root: SCNNode) {
        if root.childNode(withName: "htFNLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNLCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPoleRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNLBase(on root: SCNNode) {
        if root.childNode(withName: "htFNLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNLBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPoleRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNLShadow(on root: SCNNode) {
        if root.childNode(withName: "htFNLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNLShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPoleRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPoleRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
