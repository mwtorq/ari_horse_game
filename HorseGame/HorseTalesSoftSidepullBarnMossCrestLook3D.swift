import SceneKit
import UIKit

/// Soft HT SoftSidepullBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSidepullBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFILBlooms(on: root)
        addFILStems(on: root)
        addFILLeaves(on: root)
        addFILBees(on: root)
        addFILDew(on: root)
        addFILGrass(on: root)
        addFILButterfly(on: root)
        addFILStone(on: root)
        addFILSoil(on: root)
        addFILCloth(on: root)
        addFILBase(on: root)
        addFILShadow(on: root)
        polishSoftSidepullBarnMossCrestMaterials(on: root)
    }

    private static func addFILBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFILBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFILBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSidepullBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFILStems(on root: SCNNode) {
        if root.childNode(withName: "htFILStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFILStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSidepullBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFILLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFILLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFILLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSidepullBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFILBees(on root: SCNNode) {
        if root.childNode(withName: "htFILBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFILBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSidepullBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFILDew(on root: SCNNode) {
        if root.childNode(withName: "htFILDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFILDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSidepullBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFILGrass(on root: SCNNode) {
        if root.childNode(withName: "htFILGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFILGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSidepullBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFILButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFILButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFILButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSidepullBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFILStone(on root: SCNNode) {
        if root.childNode(withName: "htFILStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFILStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSidepullBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFILSoil(on root: SCNNode) {
        if root.childNode(withName: "htFILSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFILSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSidepullBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFILCloth(on root: SCNNode) {
        if root.childNode(withName: "htFILCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFILCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSidepullBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFILBase(on root: SCNNode) {
        if root.childNode(withName: "htFILBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFILBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSidepullBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFILShadow(on root: SCNNode) {
        if root.childNode(withName: "htFILShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFILShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSidepullBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSidepullBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
