import SceneKit
import UIKit

/// Soft HT SoftCapGasMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapGasMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEXQBlooms(on: root)
        addEXQStems(on: root)
        addEXQLeaves(on: root)
        addEXQBees(on: root)
        addEXQDew(on: root)
        addEXQGrass(on: root)
        addEXQButterfly(on: root)
        addEXQStone(on: root)
        addEXQSoil(on: root)
        addEXQCloth(on: root)
        addEXQBase(on: root)
        addEXQShadow(on: root)
        polishSoftCapGasMossCrestMaterials(on: root)
    }

    private static func addEXQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEXQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapGasMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXQStems(on root: SCNNode) {
        if root.childNode(withName: "htEXQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapGasMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEXQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapGasMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEXQBees(on root: SCNNode) {
        if root.childNode(withName: "htEXQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapGasMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXQDew(on root: SCNNode) {
        if root.childNode(withName: "htEXQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapGasMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEXQGrass(on root: SCNNode) {
        if root.childNode(withName: "htEXQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapGasMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEXQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEXQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapGasMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXQStone(on root: SCNNode) {
        if root.childNode(withName: "htEXQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapGasMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXQSoil(on root: SCNNode) {
        if root.childNode(withName: "htEXQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCapGasMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXQCloth(on root: SCNNode) {
        if root.childNode(withName: "htEXQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCapGasMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXQBase(on root: SCNNode) {
        if root.childNode(withName: "htEXQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCapGasMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXQShadow(on root: SCNNode) {
        if root.childNode(withName: "htEXQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCapGasMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapGasMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
