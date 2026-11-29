import SceneKit
import UIKit

/// Soft HT SoftSoapyBottleGasMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSoapyBottleGasMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEXZBlooms(on: root)
        addEXZStems(on: root)
        addEXZLeaves(on: root)
        addEXZBees(on: root)
        addEXZDew(on: root)
        addEXZGrass(on: root)
        addEXZButterfly(on: root)
        addEXZStone(on: root)
        addEXZSoil(on: root)
        addEXZCloth(on: root)
        addEXZBase(on: root)
        addEXZShadow(on: root)
        polishSoftSoapyBottleGasMossCrestMaterials(on: root)
    }

    private static func addEXZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEXZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSoapyBottleGasMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXZStems(on root: SCNNode) {
        if root.childNode(withName: "htEXZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSoapyBottleGasMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEXZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSoapyBottleGasMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEXZBees(on root: SCNNode) {
        if root.childNode(withName: "htEXZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSoapyBottleGasMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXZDew(on root: SCNNode) {
        if root.childNode(withName: "htEXZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSoapyBottleGasMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEXZGrass(on root: SCNNode) {
        if root.childNode(withName: "htEXZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSoapyBottleGasMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEXZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEXZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSoapyBottleGasMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXZStone(on root: SCNNode) {
        if root.childNode(withName: "htEXZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSoapyBottleGasMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXZSoil(on root: SCNNode) {
        if root.childNode(withName: "htEXZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSoapyBottleGasMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXZCloth(on root: SCNNode) {
        if root.childNode(withName: "htEXZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSoapyBottleGasMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXZBase(on root: SCNNode) {
        if root.childNode(withName: "htEXZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSoapyBottleGasMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXZShadow(on root: SCNNode) {
        if root.childNode(withName: "htEXZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSoapyBottleGasMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSoapyBottleGasMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
