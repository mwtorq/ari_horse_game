import SceneKit
import UIKit

/// Soft HT SoftKindlingBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKindlingBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYqeBlooms(on: root)
        addYqeStems(on: root)
        addYqeLeaves(on: root)
        addYqeBees(on: root)
        addYqeDew(on: root)
        addYqeGrass(on: root)
        addYqeButterfly(on: root)
        addYqeStone(on: root)
        addYqeSoil(on: root)
        addYqeCloth(on: root)
        addYqeBase(on: root)
        addYqeShadow(on: root)
        polishSoftKindlingBoxMossCrestMaterials(on: root)
    }

    private static func addYqeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYqeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYqeBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softKindlingBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYqeStems(on root: SCNNode) {
        if root.childNode(withName: "htYqeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYqeStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softKindlingBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYqeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYqeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYqeLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softKindlingBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYqeBees(on root: SCNNode) {
        if root.childNode(withName: "htYqeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYqeBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softKindlingBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYqeDew(on root: SCNNode) {
        if root.childNode(withName: "htYqeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYqeDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softKindlingBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYqeGrass(on root: SCNNode) {
        if root.childNode(withName: "htYqeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYqeGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softKindlingBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYqeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYqeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYqeButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softKindlingBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYqeStone(on root: SCNNode) {
        if root.childNode(withName: "htYqeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYqeStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softKindlingBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYqeSoil(on root: SCNNode) {
        if root.childNode(withName: "htYqeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYqeSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKindlingBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYqeCloth(on root: SCNNode) {
        if root.childNode(withName: "htYqeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYqeCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKindlingBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYqeBase(on root: SCNNode) {
        if root.childNode(withName: "htYqeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYqeBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKindlingBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYqeShadow(on root: SCNNode) {
        if root.childNode(withName: "htYqeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYqeShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKindlingBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKindlingBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
