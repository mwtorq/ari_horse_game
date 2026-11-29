import SceneKit
import UIKit

/// Soft HT SoftStrapTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKOLBlooms(on: root)
        addKOLStems(on: root)
        addKOLLeaves(on: root)
        addKOLBees(on: root)
        addKOLDew(on: root)
        addKOLGrass(on: root)
        addKOLButterfly(on: root)
        addKOLStone(on: root)
        addKOLSoil(on: root)
        addKOLCloth(on: root)
        addKOLBase(on: root)
        addKOLShadow(on: root)
        polishSoftStrapTrayBarnMossCrestMaterials(on: root)
    }

    private static func addKOLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKOLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOLStems(on root: SCNNode) {
        if root.childNode(withName: "htKOLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKOLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKOLBees(on root: SCNNode) {
        if root.childNode(withName: "htKOLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOLDew(on root: SCNNode) {
        if root.childNode(withName: "htKOLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKOLGrass(on root: SCNNode) {
        if root.childNode(withName: "htKOLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKOLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKOLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOLStone(on root: SCNNode) {
        if root.childNode(withName: "htKOLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOLSoil(on root: SCNNode) {
        if root.childNode(withName: "htKOLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStrapTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOLCloth(on root: SCNNode) {
        if root.childNode(withName: "htKOLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStrapTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOLBase(on root: SCNNode) {
        if root.childNode(withName: "htKOLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStrapTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOLShadow(on root: SCNNode) {
        if root.childNode(withName: "htKOLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStrapTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
