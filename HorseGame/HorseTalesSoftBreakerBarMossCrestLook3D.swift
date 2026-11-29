import SceneKit
import UIKit

/// Soft HT SoftBreakerBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreakerBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCVLBlooms(on: root)
        addCVLStems(on: root)
        addCVLLeaves(on: root)
        addCVLBees(on: root)
        addCVLDew(on: root)
        addCVLGrass(on: root)
        addCVLButterfly(on: root)
        addCVLStone(on: root)
        addCVLSoil(on: root)
        addCVLCloth(on: root)
        addCVLBase(on: root)
        addCVLShadow(on: root)
        polishSoftBreakerBarMossCrestMaterials(on: root)
    }

    private static func addCVLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCVLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVLBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreakerBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVLStems(on root: SCNNode) {
        if root.childNode(withName: "htCVLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVLStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreakerBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCVLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVLLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreakerBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCVLBees(on root: SCNNode) {
        if root.childNode(withName: "htCVLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVLBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreakerBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVLDew(on root: SCNNode) {
        if root.childNode(withName: "htCVLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVLDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreakerBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCVLGrass(on root: SCNNode) {
        if root.childNode(withName: "htCVLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVLGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreakerBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCVLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCVLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVLButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreakerBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVLStone(on root: SCNNode) {
        if root.childNode(withName: "htCVLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVLStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreakerBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVLSoil(on root: SCNNode) {
        if root.childNode(withName: "htCVLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVLSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreakerBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVLCloth(on root: SCNNode) {
        if root.childNode(withName: "htCVLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVLCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreakerBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVLBase(on root: SCNNode) {
        if root.childNode(withName: "htCVLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVLBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreakerBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVLShadow(on root: SCNNode) {
        if root.childNode(withName: "htCVLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVLShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreakerBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreakerBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
