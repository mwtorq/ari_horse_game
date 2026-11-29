import SceneKit
import UIKit

/// Soft HT SoftTipCleanerGasMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTipCleanerGasMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEXDBlooms(on: root)
        addEXDStems(on: root)
        addEXDLeaves(on: root)
        addEXDBees(on: root)
        addEXDDew(on: root)
        addEXDGrass(on: root)
        addEXDButterfly(on: root)
        addEXDStone(on: root)
        addEXDSoil(on: root)
        addEXDCloth(on: root)
        addEXDBase(on: root)
        addEXDShadow(on: root)
        polishSoftTipCleanerGasMossCrestMaterials(on: root)
    }

    private static func addEXDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEXDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTipCleanerGasMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXDStems(on root: SCNNode) {
        if root.childNode(withName: "htEXDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTipCleanerGasMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEXDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTipCleanerGasMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEXDBees(on root: SCNNode) {
        if root.childNode(withName: "htEXDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTipCleanerGasMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXDDew(on root: SCNNode) {
        if root.childNode(withName: "htEXDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTipCleanerGasMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEXDGrass(on root: SCNNode) {
        if root.childNode(withName: "htEXDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTipCleanerGasMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEXDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEXDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTipCleanerGasMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXDStone(on root: SCNNode) {
        if root.childNode(withName: "htEXDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTipCleanerGasMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXDSoil(on root: SCNNode) {
        if root.childNode(withName: "htEXDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTipCleanerGasMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXDCloth(on root: SCNNode) {
        if root.childNode(withName: "htEXDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTipCleanerGasMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXDBase(on root: SCNNode) {
        if root.childNode(withName: "htEXDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTipCleanerGasMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXDShadow(on root: SCNNode) {
        if root.childNode(withName: "htEXDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTipCleanerGasMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTipCleanerGasMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
