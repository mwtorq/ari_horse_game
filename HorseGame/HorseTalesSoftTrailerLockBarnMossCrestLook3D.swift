import SceneKit
import UIKit

/// Soft HT SoftTrailerLockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailerLockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFVEBlooms(on: root)
        addFVEStems(on: root)
        addFVELeaves(on: root)
        addFVEBees(on: root)
        addFVEDew(on: root)
        addFVEGrass(on: root)
        addFVEButterfly(on: root)
        addFVEStone(on: root)
        addFVESoil(on: root)
        addFVECloth(on: root)
        addFVEBase(on: root)
        addFVEShadow(on: root)
        polishSoftTrailerLockBarnMossCrestMaterials(on: root)
    }

    private static func addFVEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFVEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailerLockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVEStems(on root: SCNNode) {
        if root.childNode(withName: "htFVEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailerLockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVELeaves(on root: SCNNode) {
        if root.childNode(withName: "htFVELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailerLockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFVEBees(on root: SCNNode) {
        if root.childNode(withName: "htFVEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailerLockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVEDew(on root: SCNNode) {
        if root.childNode(withName: "htFVEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailerLockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFVEGrass(on root: SCNNode) {
        if root.childNode(withName: "htFVEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailerLockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFVEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFVEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailerLockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVEStone(on root: SCNNode) {
        if root.childNode(withName: "htFVEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailerLockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVESoil(on root: SCNNode) {
        if root.childNode(withName: "htFVESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrailerLockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVECloth(on root: SCNNode) {
        if root.childNode(withName: "htFVECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrailerLockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVEBase(on root: SCNNode) {
        if root.childNode(withName: "htFVEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrailerLockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVEShadow(on root: SCNNode) {
        if root.childNode(withName: "htFVEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrailerLockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailerLockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
