import SceneKit
import UIKit

/// Soft HT SoftApronGasMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftApronGasMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEXJBlooms(on: root)
        addEXJStems(on: root)
        addEXJLeaves(on: root)
        addEXJBees(on: root)
        addEXJDew(on: root)
        addEXJGrass(on: root)
        addEXJButterfly(on: root)
        addEXJStone(on: root)
        addEXJSoil(on: root)
        addEXJCloth(on: root)
        addEXJBase(on: root)
        addEXJShadow(on: root)
        polishSoftApronGasMossCrestMaterials(on: root)
    }

    private static func addEXJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEXJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softApronGasMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXJStems(on root: SCNNode) {
        if root.childNode(withName: "htEXJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softApronGasMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEXJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softApronGasMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEXJBees(on root: SCNNode) {
        if root.childNode(withName: "htEXJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softApronGasMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXJDew(on root: SCNNode) {
        if root.childNode(withName: "htEXJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softApronGasMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEXJGrass(on root: SCNNode) {
        if root.childNode(withName: "htEXJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softApronGasMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEXJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEXJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softApronGasMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXJStone(on root: SCNNode) {
        if root.childNode(withName: "htEXJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softApronGasMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXJSoil(on root: SCNNode) {
        if root.childNode(withName: "htEXJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softApronGasMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXJCloth(on root: SCNNode) {
        if root.childNode(withName: "htEXJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softApronGasMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXJBase(on root: SCNNode) {
        if root.childNode(withName: "htEXJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softApronGasMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXJShadow(on root: SCNNode) {
        if root.childNode(withName: "htEXJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softApronGasMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftApronGasMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
