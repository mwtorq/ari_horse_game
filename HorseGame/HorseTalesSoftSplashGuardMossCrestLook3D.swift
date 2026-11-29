import SceneKit
import UIKit

/// Soft HT SoftSplashGuardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSplashGuardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDYLBlooms(on: root)
        addDYLStems(on: root)
        addDYLLeaves(on: root)
        addDYLBees(on: root)
        addDYLDew(on: root)
        addDYLGrass(on: root)
        addDYLButterfly(on: root)
        addDYLStone(on: root)
        addDYLSoil(on: root)
        addDYLCloth(on: root)
        addDYLBase(on: root)
        addDYLShadow(on: root)
        polishSoftSplashGuardMossCrestMaterials(on: root)
    }

    private static func addDYLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDYLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYLBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSplashGuardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYLStems(on root: SCNNode) {
        if root.childNode(withName: "htDYLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYLStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSplashGuardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDYLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYLLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSplashGuardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDYLBees(on root: SCNNode) {
        if root.childNode(withName: "htDYLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYLBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSplashGuardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYLDew(on root: SCNNode) {
        if root.childNode(withName: "htDYLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYLDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSplashGuardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDYLGrass(on root: SCNNode) {
        if root.childNode(withName: "htDYLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYLGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSplashGuardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDYLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDYLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYLButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSplashGuardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYLStone(on root: SCNNode) {
        if root.childNode(withName: "htDYLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYLStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSplashGuardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYLSoil(on root: SCNNode) {
        if root.childNode(withName: "htDYLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYLSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSplashGuardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYLCloth(on root: SCNNode) {
        if root.childNode(withName: "htDYLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYLCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSplashGuardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYLBase(on root: SCNNode) {
        if root.childNode(withName: "htDYLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYLBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSplashGuardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYLShadow(on root: SCNNode) {
        if root.childNode(withName: "htDYLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYLShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSplashGuardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSplashGuardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
