import SceneKit
import UIKit

/// Soft HT SoftMixerGasMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMixerGasMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEXCBlooms(on: root)
        addEXCStems(on: root)
        addEXCLeaves(on: root)
        addEXCBees(on: root)
        addEXCDew(on: root)
        addEXCGrass(on: root)
        addEXCButterfly(on: root)
        addEXCStone(on: root)
        addEXCSoil(on: root)
        addEXCCloth(on: root)
        addEXCBase(on: root)
        addEXCShadow(on: root)
        polishSoftMixerGasMossCrestMaterials(on: root)
    }

    private static func addEXCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEXCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMixerGasMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXCStems(on root: SCNNode) {
        if root.childNode(withName: "htEXCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMixerGasMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEXCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMixerGasMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEXCBees(on root: SCNNode) {
        if root.childNode(withName: "htEXCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMixerGasMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXCDew(on root: SCNNode) {
        if root.childNode(withName: "htEXCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMixerGasMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEXCGrass(on root: SCNNode) {
        if root.childNode(withName: "htEXCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMixerGasMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEXCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEXCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMixerGasMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXCStone(on root: SCNNode) {
        if root.childNode(withName: "htEXCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMixerGasMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXCSoil(on root: SCNNode) {
        if root.childNode(withName: "htEXCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMixerGasMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXCCloth(on root: SCNNode) {
        if root.childNode(withName: "htEXCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMixerGasMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXCBase(on root: SCNNode) {
        if root.childNode(withName: "htEXCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMixerGasMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXCShadow(on root: SCNNode) {
        if root.childNode(withName: "htEXCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMixerGasMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMixerGasMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
