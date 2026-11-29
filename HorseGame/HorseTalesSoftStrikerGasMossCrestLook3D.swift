import SceneKit
import UIKit

/// Soft HT SoftStrikerGasMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrikerGasMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEXEBlooms(on: root)
        addEXEStems(on: root)
        addEXELeaves(on: root)
        addEXEBees(on: root)
        addEXEDew(on: root)
        addEXEGrass(on: root)
        addEXEButterfly(on: root)
        addEXEStone(on: root)
        addEXESoil(on: root)
        addEXECloth(on: root)
        addEXEBase(on: root)
        addEXEShadow(on: root)
        polishSoftStrikerGasMossCrestMaterials(on: root)
    }

    private static func addEXEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEXEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrikerGasMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXEStems(on root: SCNNode) {
        if root.childNode(withName: "htEXEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrikerGasMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXELeaves(on root: SCNNode) {
        if root.childNode(withName: "htEXELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrikerGasMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEXEBees(on root: SCNNode) {
        if root.childNode(withName: "htEXEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrikerGasMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXEDew(on root: SCNNode) {
        if root.childNode(withName: "htEXEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrikerGasMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEXEGrass(on root: SCNNode) {
        if root.childNode(withName: "htEXEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrikerGasMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEXEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEXEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrikerGasMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXEStone(on root: SCNNode) {
        if root.childNode(withName: "htEXEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrikerGasMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXESoil(on root: SCNNode) {
        if root.childNode(withName: "htEXESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStrikerGasMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXECloth(on root: SCNNode) {
        if root.childNode(withName: "htEXECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStrikerGasMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXEBase(on root: SCNNode) {
        if root.childNode(withName: "htEXEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStrikerGasMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXEShadow(on root: SCNNode) {
        if root.childNode(withName: "htEXEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStrikerGasMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrikerGasMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
