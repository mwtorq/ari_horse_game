import SceneKit
import UIKit

/// Soft HT SoftCupSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJCSBlooms(on: root)
        addJCSStems(on: root)
        addJCSLeaves(on: root)
        addJCSBees(on: root)
        addJCSDew(on: root)
        addJCSGrass(on: root)
        addJCSButterfly(on: root)
        addJCSStone(on: root)
        addJCSSoil(on: root)
        addJCSCloth(on: root)
        addJCSBase(on: root)
        addJCSShadow(on: root)
        polishSoftCupSprayMossCrestMaterials(on: root)
    }

    private static func addJCSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJCSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCSStems(on root: SCNNode) {
        if root.childNode(withName: "htJCSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJCSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJCSBees(on root: SCNNode) {
        if root.childNode(withName: "htJCSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCSDew(on root: SCNNode) {
        if root.childNode(withName: "htJCSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJCSGrass(on root: SCNNode) {
        if root.childNode(withName: "htJCSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJCSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJCSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCSStone(on root: SCNNode) {
        if root.childNode(withName: "htJCSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCSSoil(on root: SCNNode) {
        if root.childNode(withName: "htJCSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCupSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCSCloth(on root: SCNNode) {
        if root.childNode(withName: "htJCSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCupSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCSBase(on root: SCNNode) {
        if root.childNode(withName: "htJCSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCupSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCSShadow(on root: SCNNode) {
        if root.childNode(withName: "htJCSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCupSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
