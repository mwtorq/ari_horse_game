import SceneKit
import UIKit

/// Soft HT SoftRosetteGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosetteGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIRLBlooms(on: root)
        addIRLStems(on: root)
        addIRLLeaves(on: root)
        addIRLBees(on: root)
        addIRLDew(on: root)
        addIRLGrass(on: root)
        addIRLButterfly(on: root)
        addIRLStone(on: root)
        addIRLSoil(on: root)
        addIRLCloth(on: root)
        addIRLBase(on: root)
        addIRLShadow(on: root)
        polishSoftRosetteGreenBarnMossCrestMaterials(on: root)
    }

    private static func addIRLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIRLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosetteGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRLStems(on root: SCNNode) {
        if root.childNode(withName: "htIRLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosetteGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIRLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosetteGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIRLBees(on root: SCNNode) {
        if root.childNode(withName: "htIRLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosetteGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRLDew(on root: SCNNode) {
        if root.childNode(withName: "htIRLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosetteGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIRLGrass(on root: SCNNode) {
        if root.childNode(withName: "htIRLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosetteGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIRLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIRLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosetteGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRLStone(on root: SCNNode) {
        if root.childNode(withName: "htIRLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosetteGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRLSoil(on root: SCNNode) {
        if root.childNode(withName: "htIRLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRosetteGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRLCloth(on root: SCNNode) {
        if root.childNode(withName: "htIRLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRosetteGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRLBase(on root: SCNNode) {
        if root.childNode(withName: "htIRLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRosetteGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRLShadow(on root: SCNNode) {
        if root.childNode(withName: "htIRLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRosetteGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosetteGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
