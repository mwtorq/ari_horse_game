import SceneKit
import UIKit

/// Soft HT SoftManifoldGasMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManifoldGasMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEXUBlooms(on: root)
        addEXUStems(on: root)
        addEXULeaves(on: root)
        addEXUBees(on: root)
        addEXUDew(on: root)
        addEXUGrass(on: root)
        addEXUButterfly(on: root)
        addEXUStone(on: root)
        addEXUSoil(on: root)
        addEXUCloth(on: root)
        addEXUBase(on: root)
        addEXUShadow(on: root)
        polishSoftManifoldGasMossCrestMaterials(on: root)
    }

    private static func addEXUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEXUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softManifoldGasMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXUStems(on root: SCNNode) {
        if root.childNode(withName: "htEXUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softManifoldGasMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXULeaves(on root: SCNNode) {
        if root.childNode(withName: "htEXULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softManifoldGasMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEXUBees(on root: SCNNode) {
        if root.childNode(withName: "htEXUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softManifoldGasMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXUDew(on root: SCNNode) {
        if root.childNode(withName: "htEXUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softManifoldGasMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEXUGrass(on root: SCNNode) {
        if root.childNode(withName: "htEXUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softManifoldGasMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEXUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEXUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softManifoldGasMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXUStone(on root: SCNNode) {
        if root.childNode(withName: "htEXUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softManifoldGasMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXUSoil(on root: SCNNode) {
        if root.childNode(withName: "htEXUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softManifoldGasMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXUCloth(on root: SCNNode) {
        if root.childNode(withName: "htEXUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softManifoldGasMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXUBase(on root: SCNNode) {
        if root.childNode(withName: "htEXUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softManifoldGasMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXUShadow(on root: SCNNode) {
        if root.childNode(withName: "htEXUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softManifoldGasMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManifoldGasMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
