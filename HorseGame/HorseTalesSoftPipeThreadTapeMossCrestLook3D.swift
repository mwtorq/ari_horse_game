import SceneKit
import UIKit

/// Soft HT SoftPipeThreadTapeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPipeThreadTapeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCSSBlooms(on: root)
        addCSSStems(on: root)
        addCSSLeaves(on: root)
        addCSSBees(on: root)
        addCSSDew(on: root)
        addCSSGrass(on: root)
        addCSSButterfly(on: root)
        addCSSStone(on: root)
        addCSSSoil(on: root)
        addCSSCloth(on: root)
        addCSSBase(on: root)
        addCSSShadow(on: root)
        polishSoftPipeThreadTapeMossCrestMaterials(on: root)
    }

    private static func addCSSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCSSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSSBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPipeThreadTapeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSSStems(on root: SCNNode) {
        if root.childNode(withName: "htCSSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSSStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPipeThreadTapeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCSSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSSLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPipeThreadTapeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCSSBees(on root: SCNNode) {
        if root.childNode(withName: "htCSSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSSBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPipeThreadTapeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSSDew(on root: SCNNode) {
        if root.childNode(withName: "htCSSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSSDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPipeThreadTapeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCSSGrass(on root: SCNNode) {
        if root.childNode(withName: "htCSSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSSGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPipeThreadTapeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCSSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCSSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSSButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPipeThreadTapeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSSStone(on root: SCNNode) {
        if root.childNode(withName: "htCSSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSSStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPipeThreadTapeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSSSoil(on root: SCNNode) {
        if root.childNode(withName: "htCSSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSSSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPipeThreadTapeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSSCloth(on root: SCNNode) {
        if root.childNode(withName: "htCSSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSSCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPipeThreadTapeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSSBase(on root: SCNNode) {
        if root.childNode(withName: "htCSSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSSBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPipeThreadTapeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSSShadow(on root: SCNNode) {
        if root.childNode(withName: "htCSSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSSShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPipeThreadTapeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPipeThreadTapeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
