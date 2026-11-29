import SceneKit
import UIKit

/// Soft HT SoftTrailerSafetyChainMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailerSafetyChainMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFUYBlooms(on: root)
        addFUYStems(on: root)
        addFUYLeaves(on: root)
        addFUYBees(on: root)
        addFUYDew(on: root)
        addFUYGrass(on: root)
        addFUYButterfly(on: root)
        addFUYStone(on: root)
        addFUYSoil(on: root)
        addFUYCloth(on: root)
        addFUYBase(on: root)
        addFUYShadow(on: root)
        polishSoftTrailerSafetyChainMossCrestMaterials(on: root)
    }

    private static func addFUYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFUYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailerSafetyChainMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUYStems(on root: SCNNode) {
        if root.childNode(withName: "htFUYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailerSafetyChainMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFUYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailerSafetyChainMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFUYBees(on root: SCNNode) {
        if root.childNode(withName: "htFUYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailerSafetyChainMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUYDew(on root: SCNNode) {
        if root.childNode(withName: "htFUYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailerSafetyChainMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFUYGrass(on root: SCNNode) {
        if root.childNode(withName: "htFUYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailerSafetyChainMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFUYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFUYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailerSafetyChainMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUYStone(on root: SCNNode) {
        if root.childNode(withName: "htFUYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailerSafetyChainMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUYSoil(on root: SCNNode) {
        if root.childNode(withName: "htFUYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailerSafetyChainMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUYCloth(on root: SCNNode) {
        if root.childNode(withName: "htFUYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailerSafetyChainMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUYBase(on root: SCNNode) {
        if root.childNode(withName: "htFUYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailerSafetyChainMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUYShadow(on root: SCNNode) {
        if root.childNode(withName: "htFUYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailerSafetyChainMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailerSafetyChainMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
