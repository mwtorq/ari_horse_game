import SceneKit
import UIKit

/// Soft HT SoftBreechesBeltBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesBeltBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIHOBlooms(on: root)
        addIHOStems(on: root)
        addIHOLeaves(on: root)
        addIHOBees(on: root)
        addIHODew(on: root)
        addIHOGrass(on: root)
        addIHOButterfly(on: root)
        addIHOStone(on: root)
        addIHOSoil(on: root)
        addIHOCloth(on: root)
        addIHOBase(on: root)
        addIHOShadow(on: root)
        polishSoftBreechesBeltBarnMossCrestMaterials(on: root)
    }

    private static func addIHOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIHOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesBeltBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHOStems(on root: SCNNode) {
        if root.childNode(withName: "htIHOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesBeltBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIHOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesBeltBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIHOBees(on root: SCNNode) {
        if root.childNode(withName: "htIHOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesBeltBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHODew(on root: SCNNode) {
        if root.childNode(withName: "htIHODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesBeltBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIHOGrass(on root: SCNNode) {
        if root.childNode(withName: "htIHOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesBeltBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIHOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIHOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesBeltBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHOStone(on root: SCNNode) {
        if root.childNode(withName: "htIHOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesBeltBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHOSoil(on root: SCNNode) {
        if root.childNode(withName: "htIHOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreechesBeltBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHOCloth(on root: SCNNode) {
        if root.childNode(withName: "htIHOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreechesBeltBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHOBase(on root: SCNNode) {
        if root.childNode(withName: "htIHOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreechesBeltBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHOShadow(on root: SCNNode) {
        if root.childNode(withName: "htIHOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreechesBeltBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesBeltBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
