import SceneKit
import UIKit

/// Soft HT SoftPigtailGasMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPigtailGasMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEXVBlooms(on: root)
        addEXVStems(on: root)
        addEXVLeaves(on: root)
        addEXVBees(on: root)
        addEXVDew(on: root)
        addEXVGrass(on: root)
        addEXVButterfly(on: root)
        addEXVStone(on: root)
        addEXVSoil(on: root)
        addEXVCloth(on: root)
        addEXVBase(on: root)
        addEXVShadow(on: root)
        polishSoftPigtailGasMossCrestMaterials(on: root)
    }

    private static func addEXVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEXVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softPigtailGasMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXVStems(on root: SCNNode) {
        if root.childNode(withName: "htEXVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softPigtailGasMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEXVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softPigtailGasMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEXVBees(on root: SCNNode) {
        if root.childNode(withName: "htEXVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softPigtailGasMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXVDew(on root: SCNNode) {
        if root.childNode(withName: "htEXVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softPigtailGasMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEXVGrass(on root: SCNNode) {
        if root.childNode(withName: "htEXVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softPigtailGasMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEXVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEXVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softPigtailGasMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXVStone(on root: SCNNode) {
        if root.childNode(withName: "htEXVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softPigtailGasMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXVSoil(on root: SCNNode) {
        if root.childNode(withName: "htEXVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPigtailGasMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXVCloth(on root: SCNNode) {
        if root.childNode(withName: "htEXVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPigtailGasMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXVBase(on root: SCNNode) {
        if root.childNode(withName: "htEXVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPigtailGasMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXVShadow(on root: SCNNode) {
        if root.childNode(withName: "htEXVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPigtailGasMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPigtailGasMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
