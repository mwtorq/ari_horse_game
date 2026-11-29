import SceneKit
import UIKit

/// Soft HT SoftTwinHoseGasMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTwinHoseGasMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEXABlooms(on: root)
        addEXAStems(on: root)
        addEXALeaves(on: root)
        addEXABees(on: root)
        addEXADew(on: root)
        addEXAGrass(on: root)
        addEXAButterfly(on: root)
        addEXAStone(on: root)
        addEXASoil(on: root)
        addEXACloth(on: root)
        addEXABase(on: root)
        addEXAShadow(on: root)
        polishSoftTwinHoseGasMossCrestMaterials(on: root)
    }

    private static func addEXABlooms(on root: SCNNode) {
        if root.childNode(withName: "htEXABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTwinHoseGasMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXAStems(on root: SCNNode) {
        if root.childNode(withName: "htEXAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTwinHoseGasMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXALeaves(on root: SCNNode) {
        if root.childNode(withName: "htEXALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTwinHoseGasMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEXABees(on root: SCNNode) {
        if root.childNode(withName: "htEXABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTwinHoseGasMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXADew(on root: SCNNode) {
        if root.childNode(withName: "htEXADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTwinHoseGasMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEXAGrass(on root: SCNNode) {
        if root.childNode(withName: "htEXAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTwinHoseGasMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEXAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEXAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTwinHoseGasMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXAStone(on root: SCNNode) {
        if root.childNode(withName: "htEXAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTwinHoseGasMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXASoil(on root: SCNNode) {
        if root.childNode(withName: "htEXASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTwinHoseGasMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXACloth(on root: SCNNode) {
        if root.childNode(withName: "htEXACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTwinHoseGasMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXABase(on root: SCNNode) {
        if root.childNode(withName: "htEXABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTwinHoseGasMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXAShadow(on root: SCNNode) {
        if root.childNode(withName: "htEXAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTwinHoseGasMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTwinHoseGasMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
