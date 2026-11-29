import SceneKit
import UIKit

/// Soft HT SoftBootLegCleanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLegCleanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHTLBlooms(on: root)
        addHTLStems(on: root)
        addHTLLeaves(on: root)
        addHTLBees(on: root)
        addHTLDew(on: root)
        addHTLGrass(on: root)
        addHTLButterfly(on: root)
        addHTLStone(on: root)
        addHTLSoil(on: root)
        addHTLCloth(on: root)
        addHTLBase(on: root)
        addHTLShadow(on: root)
        polishSoftBootLegCleanMossCrestMaterials(on: root)
    }

    private static func addHTLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHTLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLegCleanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTLStems(on root: SCNNode) {
        if root.childNode(withName: "htHTLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLegCleanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHTLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLegCleanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHTLBees(on root: SCNNode) {
        if root.childNode(withName: "htHTLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLegCleanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTLDew(on root: SCNNode) {
        if root.childNode(withName: "htHTLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLegCleanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHTLGrass(on root: SCNNode) {
        if root.childNode(withName: "htHTLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLegCleanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHTLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHTLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLegCleanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTLStone(on root: SCNNode) {
        if root.childNode(withName: "htHTLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLegCleanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTLSoil(on root: SCNNode) {
        if root.childNode(withName: "htHTLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootLegCleanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTLCloth(on root: SCNNode) {
        if root.childNode(withName: "htHTLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootLegCleanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTLBase(on root: SCNNode) {
        if root.childNode(withName: "htHTLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootLegCleanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTLShadow(on root: SCNNode) {
        if root.childNode(withName: "htHTLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootLegCleanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLegCleanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
