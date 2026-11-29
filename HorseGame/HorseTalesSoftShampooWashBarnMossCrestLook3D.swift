import SceneKit
import UIKit

/// Soft HT SoftShampooWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShampooWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFRXBlooms(on: root)
        addFRXStems(on: root)
        addFRXLeaves(on: root)
        addFRXBees(on: root)
        addFRXDew(on: root)
        addFRXGrass(on: root)
        addFRXButterfly(on: root)
        addFRXStone(on: root)
        addFRXSoil(on: root)
        addFRXCloth(on: root)
        addFRXBase(on: root)
        addFRXShadow(on: root)
        polishSoftShampooWashBarnMossCrestMaterials(on: root)
    }

    private static func addFRXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFRXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softShampooWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRXStems(on root: SCNNode) {
        if root.childNode(withName: "htFRXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softShampooWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFRXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softShampooWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFRXBees(on root: SCNNode) {
        if root.childNode(withName: "htFRXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softShampooWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRXDew(on root: SCNNode) {
        if root.childNode(withName: "htFRXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softShampooWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFRXGrass(on root: SCNNode) {
        if root.childNode(withName: "htFRXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softShampooWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFRXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFRXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softShampooWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRXStone(on root: SCNNode) {
        if root.childNode(withName: "htFRXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softShampooWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRXSoil(on root: SCNNode) {
        if root.childNode(withName: "htFRXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShampooWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRXCloth(on root: SCNNode) {
        if root.childNode(withName: "htFRXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShampooWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRXBase(on root: SCNNode) {
        if root.childNode(withName: "htFRXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShampooWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRXShadow(on root: SCNNode) {
        if root.childNode(withName: "htFRXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShampooWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShampooWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
