import SceneKit
import UIKit

/// Soft HT SoftJacketClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacketClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIJLBlooms(on: root)
        addIJLStems(on: root)
        addIJLLeaves(on: root)
        addIJLBees(on: root)
        addIJLDew(on: root)
        addIJLGrass(on: root)
        addIJLButterfly(on: root)
        addIJLStone(on: root)
        addIJLSoil(on: root)
        addIJLCloth(on: root)
        addIJLBase(on: root)
        addIJLShadow(on: root)
        polishSoftJacketClockBarnMossCrestMaterials(on: root)
    }

    private static func addIJLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIJLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacketClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJLStems(on root: SCNNode) {
        if root.childNode(withName: "htIJLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacketClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIJLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacketClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIJLBees(on root: SCNNode) {
        if root.childNode(withName: "htIJLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacketClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJLDew(on root: SCNNode) {
        if root.childNode(withName: "htIJLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacketClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIJLGrass(on root: SCNNode) {
        if root.childNode(withName: "htIJLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacketClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIJLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIJLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacketClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJLStone(on root: SCNNode) {
        if root.childNode(withName: "htIJLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacketClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJLSoil(on root: SCNNode) {
        if root.childNode(withName: "htIJLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJacketClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJLCloth(on root: SCNNode) {
        if root.childNode(withName: "htIJLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJacketClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJLBase(on root: SCNNode) {
        if root.childNode(withName: "htIJLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJacketClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJLShadow(on root: SCNNode) {
        if root.childNode(withName: "htIJLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJacketClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacketClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
