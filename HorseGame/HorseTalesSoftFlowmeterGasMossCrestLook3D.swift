import SceneKit
import UIKit

/// Soft HT SoftFlowmeterGasMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlowmeterGasMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEXTBlooms(on: root)
        addEXTStems(on: root)
        addEXTLeaves(on: root)
        addEXTBees(on: root)
        addEXTDew(on: root)
        addEXTGrass(on: root)
        addEXTButterfly(on: root)
        addEXTStone(on: root)
        addEXTSoil(on: root)
        addEXTCloth(on: root)
        addEXTBase(on: root)
        addEXTShadow(on: root)
        polishSoftFlowmeterGasMossCrestMaterials(on: root)
    }

    private static func addEXTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEXTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlowmeterGasMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXTStems(on root: SCNNode) {
        if root.childNode(withName: "htEXTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlowmeterGasMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEXTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlowmeterGasMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEXTBees(on root: SCNNode) {
        if root.childNode(withName: "htEXTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlowmeterGasMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXTDew(on root: SCNNode) {
        if root.childNode(withName: "htEXTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlowmeterGasMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEXTGrass(on root: SCNNode) {
        if root.childNode(withName: "htEXTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlowmeterGasMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEXTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEXTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlowmeterGasMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXTStone(on root: SCNNode) {
        if root.childNode(withName: "htEXTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlowmeterGasMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXTSoil(on root: SCNNode) {
        if root.childNode(withName: "htEXTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlowmeterGasMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXTCloth(on root: SCNNode) {
        if root.childNode(withName: "htEXTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlowmeterGasMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXTBase(on root: SCNNode) {
        if root.childNode(withName: "htEXTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlowmeterGasMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXTShadow(on root: SCNNode) {
        if root.childNode(withName: "htEXTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlowmeterGasMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlowmeterGasMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
