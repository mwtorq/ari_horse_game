import SceneKit
import UIKit

/// Soft HT SoftCoreTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJYLBlooms(on: root)
        addJYLStems(on: root)
        addJYLLeaves(on: root)
        addJYLBees(on: root)
        addJYLDew(on: root)
        addJYLGrass(on: root)
        addJYLButterfly(on: root)
        addJYLStone(on: root)
        addJYLSoil(on: root)
        addJYLCloth(on: root)
        addJYLBase(on: root)
        addJYLShadow(on: root)
        polishSoftCoreTrayBarnMossCrestMaterials(on: root)
    }

    private static func addJYLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJYLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYLStems(on root: SCNNode) {
        if root.childNode(withName: "htJYLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJYLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJYLBees(on root: SCNNode) {
        if root.childNode(withName: "htJYLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYLDew(on root: SCNNode) {
        if root.childNode(withName: "htJYLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJYLGrass(on root: SCNNode) {
        if root.childNode(withName: "htJYLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJYLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJYLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYLStone(on root: SCNNode) {
        if root.childNode(withName: "htJYLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYLSoil(on root: SCNNode) {
        if root.childNode(withName: "htJYLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoreTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYLCloth(on root: SCNNode) {
        if root.childNode(withName: "htJYLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoreTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYLBase(on root: SCNNode) {
        if root.childNode(withName: "htJYLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoreTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYLShadow(on root: SCNNode) {
        if root.childNode(withName: "htJYLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoreTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
