import SceneKit
import UIKit

/// Soft HT SoftStrapGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKNLBlooms(on: root)
        addKNLStems(on: root)
        addKNLLeaves(on: root)
        addKNLBees(on: root)
        addKNLDew(on: root)
        addKNLGrass(on: root)
        addKNLButterfly(on: root)
        addKNLStone(on: root)
        addKNLSoil(on: root)
        addKNLCloth(on: root)
        addKNLBase(on: root)
        addKNLShadow(on: root)
        polishSoftStrapGreenBarnMossCrestMaterials(on: root)
    }

    private static func addKNLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKNLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNLStems(on root: SCNNode) {
        if root.childNode(withName: "htKNLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKNLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKNLBees(on root: SCNNode) {
        if root.childNode(withName: "htKNLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNLDew(on root: SCNNode) {
        if root.childNode(withName: "htKNLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKNLGrass(on root: SCNNode) {
        if root.childNode(withName: "htKNLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKNLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKNLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNLStone(on root: SCNNode) {
        if root.childNode(withName: "htKNLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNLSoil(on root: SCNNode) {
        if root.childNode(withName: "htKNLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStrapGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNLCloth(on root: SCNNode) {
        if root.childNode(withName: "htKNLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStrapGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNLBase(on root: SCNNode) {
        if root.childNode(withName: "htKNLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStrapGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNLShadow(on root: SCNNode) {
        if root.childNode(withName: "htKNLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStrapGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
