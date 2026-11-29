import SceneKit
import UIKit

/// Soft HT SoftSlowFeederBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSlowFeederBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFYLBlooms(on: root)
        addFYLStems(on: root)
        addFYLLeaves(on: root)
        addFYLBees(on: root)
        addFYLDew(on: root)
        addFYLGrass(on: root)
        addFYLButterfly(on: root)
        addFYLStone(on: root)
        addFYLSoil(on: root)
        addFYLCloth(on: root)
        addFYLBase(on: root)
        addFYLShadow(on: root)
        polishSoftSlowFeederBarnMossCrestMaterials(on: root)
    }

    private static func addFYLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFYLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSlowFeederBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYLStems(on root: SCNNode) {
        if root.childNode(withName: "htFYLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSlowFeederBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFYLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSlowFeederBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFYLBees(on root: SCNNode) {
        if root.childNode(withName: "htFYLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSlowFeederBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYLDew(on root: SCNNode) {
        if root.childNode(withName: "htFYLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSlowFeederBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFYLGrass(on root: SCNNode) {
        if root.childNode(withName: "htFYLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSlowFeederBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFYLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFYLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSlowFeederBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYLStone(on root: SCNNode) {
        if root.childNode(withName: "htFYLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSlowFeederBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYLSoil(on root: SCNNode) {
        if root.childNode(withName: "htFYLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSlowFeederBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYLCloth(on root: SCNNode) {
        if root.childNode(withName: "htFYLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSlowFeederBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYLBase(on root: SCNNode) {
        if root.childNode(withName: "htFYLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSlowFeederBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYLShadow(on root: SCNNode) {
        if root.childNode(withName: "htFYLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSlowFeederBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSlowFeederBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
