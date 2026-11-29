import SceneKit
import UIKit

/// Soft HT SoftCartGasMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCartGasMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEXOBlooms(on: root)
        addEXOStems(on: root)
        addEXOLeaves(on: root)
        addEXOBees(on: root)
        addEXODew(on: root)
        addEXOGrass(on: root)
        addEXOButterfly(on: root)
        addEXOStone(on: root)
        addEXOSoil(on: root)
        addEXOCloth(on: root)
        addEXOBase(on: root)
        addEXOShadow(on: root)
        polishSoftCartGasMossCrestMaterials(on: root)
    }

    private static func addEXOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEXOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCartGasMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXOStems(on root: SCNNode) {
        if root.childNode(withName: "htEXOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCartGasMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEXOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCartGasMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEXOBees(on root: SCNNode) {
        if root.childNode(withName: "htEXOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCartGasMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXODew(on root: SCNNode) {
        if root.childNode(withName: "htEXODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCartGasMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEXOGrass(on root: SCNNode) {
        if root.childNode(withName: "htEXOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCartGasMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEXOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEXOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCartGasMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXOStone(on root: SCNNode) {
        if root.childNode(withName: "htEXOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCartGasMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXOSoil(on root: SCNNode) {
        if root.childNode(withName: "htEXOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCartGasMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXOCloth(on root: SCNNode) {
        if root.childNode(withName: "htEXOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCartGasMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXOBase(on root: SCNNode) {
        if root.childNode(withName: "htEXOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCartGasMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXOShadow(on root: SCNNode) {
        if root.childNode(withName: "htEXOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCartGasMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCartGasMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
