import SceneKit
import UIKit

/// Soft HT SoftBootFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIFOBlooms(on: root)
        addIFOStems(on: root)
        addIFOLeaves(on: root)
        addIFOBees(on: root)
        addIFODew(on: root)
        addIFOGrass(on: root)
        addIFOButterfly(on: root)
        addIFOStone(on: root)
        addIFOSoil(on: root)
        addIFOCloth(on: root)
        addIFOBase(on: root)
        addIFOShadow(on: root)
        polishSoftBootFitBarnMossCrestMaterials(on: root)
    }

    private static func addIFOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIFOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFOStems(on root: SCNNode) {
        if root.childNode(withName: "htIFOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIFOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIFOBees(on root: SCNNode) {
        if root.childNode(withName: "htIFOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFODew(on root: SCNNode) {
        if root.childNode(withName: "htIFODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIFOGrass(on root: SCNNode) {
        if root.childNode(withName: "htIFOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIFOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIFOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFOStone(on root: SCNNode) {
        if root.childNode(withName: "htIFOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFOSoil(on root: SCNNode) {
        if root.childNode(withName: "htIFOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFOCloth(on root: SCNNode) {
        if root.childNode(withName: "htIFOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFOBase(on root: SCNNode) {
        if root.childNode(withName: "htIFOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFOShadow(on root: SCNNode) {
        if root.childNode(withName: "htIFOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
