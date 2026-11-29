import SceneKit
import UIKit

/// Soft HT SoftForgeGasMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftForgeGasMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEYABlooms(on: root)
        addEYAStems(on: root)
        addEYALeaves(on: root)
        addEYABees(on: root)
        addEYADew(on: root)
        addEYAGrass(on: root)
        addEYAButterfly(on: root)
        addEYAStone(on: root)
        addEYASoil(on: root)
        addEYACloth(on: root)
        addEYABase(on: root)
        addEYAShadow(on: root)
        polishSoftForgeGasMossCrestMaterials(on: root)
    }

    private static func addEYABlooms(on root: SCNNode) {
        if root.childNode(withName: "htEYABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softForgeGasMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYAStems(on root: SCNNode) {
        if root.childNode(withName: "htEYAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softForgeGasMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYALeaves(on root: SCNNode) {
        if root.childNode(withName: "htEYALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softForgeGasMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEYABees(on root: SCNNode) {
        if root.childNode(withName: "htEYABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softForgeGasMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYADew(on root: SCNNode) {
        if root.childNode(withName: "htEYADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softForgeGasMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEYAGrass(on root: SCNNode) {
        if root.childNode(withName: "htEYAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softForgeGasMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEYAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEYAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softForgeGasMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYAStone(on root: SCNNode) {
        if root.childNode(withName: "htEYAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softForgeGasMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYASoil(on root: SCNNode) {
        if root.childNode(withName: "htEYASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softForgeGasMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYACloth(on root: SCNNode) {
        if root.childNode(withName: "htEYACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softForgeGasMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYABase(on root: SCNNode) {
        if root.childNode(withName: "htEYABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softForgeGasMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYAShadow(on root: SCNNode) {
        if root.childNode(withName: "htEYAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softForgeGasMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftForgeGasMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
