import SceneKit
import UIKit

/// Soft HT SoftHelmetHarnessMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetHarnessMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addICRBlooms(on: root)
        addICRStems(on: root)
        addICRLeaves(on: root)
        addICRBees(on: root)
        addICRDew(on: root)
        addICRGrass(on: root)
        addICRButterfly(on: root)
        addICRStone(on: root)
        addICRSoil(on: root)
        addICRCloth(on: root)
        addICRBase(on: root)
        addICRShadow(on: root)
        polishSoftHelmetHarnessMossCrestMaterials(on: root)
    }

    private static func addICRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htICRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetHarnessMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICRStems(on root: SCNNode) {
        if root.childNode(withName: "htICRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetHarnessMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htICRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetHarnessMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addICRBees(on root: SCNNode) {
        if root.childNode(withName: "htICRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetHarnessMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICRDew(on root: SCNNode) {
        if root.childNode(withName: "htICRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetHarnessMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addICRGrass(on root: SCNNode) {
        if root.childNode(withName: "htICRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetHarnessMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addICRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htICRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetHarnessMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICRStone(on root: SCNNode) {
        if root.childNode(withName: "htICRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetHarnessMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICRSoil(on root: SCNNode) {
        if root.childNode(withName: "htICRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHelmetHarnessMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICRCloth(on root: SCNNode) {
        if root.childNode(withName: "htICRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHelmetHarnessMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICRBase(on root: SCNNode) {
        if root.childNode(withName: "htICRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHelmetHarnessMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICRShadow(on root: SCNNode) {
        if root.childNode(withName: "htICRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHelmetHarnessMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetHarnessMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
