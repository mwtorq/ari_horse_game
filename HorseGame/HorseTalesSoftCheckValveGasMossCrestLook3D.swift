import SceneKit
import UIKit

/// Soft HT SoftCheckValveGasMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCheckValveGasMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEWZBlooms(on: root)
        addEWZStems(on: root)
        addEWZLeaves(on: root)
        addEWZBees(on: root)
        addEWZDew(on: root)
        addEWZGrass(on: root)
        addEWZButterfly(on: root)
        addEWZStone(on: root)
        addEWZSoil(on: root)
        addEWZCloth(on: root)
        addEWZBase(on: root)
        addEWZShadow(on: root)
        polishSoftCheckValveGasMossCrestMaterials(on: root)
    }

    private static func addEWZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEWZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCheckValveGasMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWZStems(on root: SCNNode) {
        if root.childNode(withName: "htEWZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCheckValveGasMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEWZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCheckValveGasMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEWZBees(on root: SCNNode) {
        if root.childNode(withName: "htEWZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCheckValveGasMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWZDew(on root: SCNNode) {
        if root.childNode(withName: "htEWZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCheckValveGasMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEWZGrass(on root: SCNNode) {
        if root.childNode(withName: "htEWZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCheckValveGasMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEWZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEWZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCheckValveGasMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWZStone(on root: SCNNode) {
        if root.childNode(withName: "htEWZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCheckValveGasMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWZSoil(on root: SCNNode) {
        if root.childNode(withName: "htEWZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCheckValveGasMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWZCloth(on root: SCNNode) {
        if root.childNode(withName: "htEWZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCheckValveGasMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWZBase(on root: SCNNode) {
        if root.childNode(withName: "htEWZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCheckValveGasMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWZShadow(on root: SCNNode) {
        if root.childNode(withName: "htEWZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCheckValveGasMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCheckValveGasMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
