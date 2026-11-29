import SceneKit
import UIKit

/// Soft HT SoftGogglesGasMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGogglesGasMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEXGBlooms(on: root)
        addEXGStems(on: root)
        addEXGLeaves(on: root)
        addEXGBees(on: root)
        addEXGDew(on: root)
        addEXGGrass(on: root)
        addEXGButterfly(on: root)
        addEXGStone(on: root)
        addEXGSoil(on: root)
        addEXGCloth(on: root)
        addEXGBase(on: root)
        addEXGShadow(on: root)
        polishSoftGogglesGasMossCrestMaterials(on: root)
    }

    private static func addEXGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEXGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGogglesGasMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXGStems(on root: SCNNode) {
        if root.childNode(withName: "htEXGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGogglesGasMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEXGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGogglesGasMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEXGBees(on root: SCNNode) {
        if root.childNode(withName: "htEXGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGogglesGasMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXGDew(on root: SCNNode) {
        if root.childNode(withName: "htEXGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGogglesGasMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEXGGrass(on root: SCNNode) {
        if root.childNode(withName: "htEXGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGogglesGasMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEXGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEXGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGogglesGasMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXGStone(on root: SCNNode) {
        if root.childNode(withName: "htEXGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGogglesGasMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXGSoil(on root: SCNNode) {
        if root.childNode(withName: "htEXGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGogglesGasMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXGCloth(on root: SCNNode) {
        if root.childNode(withName: "htEXGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGogglesGasMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXGBase(on root: SCNNode) {
        if root.childNode(withName: "htEXGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGogglesGasMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXGShadow(on root: SCNNode) {
        if root.childNode(withName: "htEXGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGogglesGasMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGogglesGasMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
