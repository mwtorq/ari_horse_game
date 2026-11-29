import SceneKit
import UIKit

/// Soft HT SoftMiniRugBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMiniRugBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFZRBlooms(on: root)
        addFZRStems(on: root)
        addFZRLeaves(on: root)
        addFZRBees(on: root)
        addFZRDew(on: root)
        addFZRGrass(on: root)
        addFZRButterfly(on: root)
        addFZRStone(on: root)
        addFZRSoil(on: root)
        addFZRCloth(on: root)
        addFZRBase(on: root)
        addFZRShadow(on: root)
        polishSoftMiniRugBarnMossCrestMaterials(on: root)
    }

    private static func addFZRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFZRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMiniRugBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZRStems(on root: SCNNode) {
        if root.childNode(withName: "htFZRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMiniRugBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFZRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMiniRugBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFZRBees(on root: SCNNode) {
        if root.childNode(withName: "htFZRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMiniRugBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZRDew(on root: SCNNode) {
        if root.childNode(withName: "htFZRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMiniRugBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFZRGrass(on root: SCNNode) {
        if root.childNode(withName: "htFZRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMiniRugBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFZRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFZRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMiniRugBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZRStone(on root: SCNNode) {
        if root.childNode(withName: "htFZRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMiniRugBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZRSoil(on root: SCNNode) {
        if root.childNode(withName: "htFZRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMiniRugBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZRCloth(on root: SCNNode) {
        if root.childNode(withName: "htFZRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMiniRugBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZRBase(on root: SCNNode) {
        if root.childNode(withName: "htFZRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMiniRugBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZRShadow(on root: SCNNode) {
        if root.childNode(withName: "htFZRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMiniRugBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMiniRugBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
