import SceneKit
import UIKit

/// Soft HT SoftPlaqueRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaqueRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIXOBlooms(on: root)
        addIXOStems(on: root)
        addIXOLeaves(on: root)
        addIXOBees(on: root)
        addIXODew(on: root)
        addIXOGrass(on: root)
        addIXOButterfly(on: root)
        addIXOStone(on: root)
        addIXOSoil(on: root)
        addIXOCloth(on: root)
        addIXOBase(on: root)
        addIXOShadow(on: root)
        polishSoftPlaqueRedBarnMossCrestMaterials(on: root)
    }

    private static func addIXOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIXOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaqueRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXOStems(on root: SCNNode) {
        if root.childNode(withName: "htIXOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaqueRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIXOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaqueRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIXOBees(on root: SCNNode) {
        if root.childNode(withName: "htIXOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaqueRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXODew(on root: SCNNode) {
        if root.childNode(withName: "htIXODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaqueRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIXOGrass(on root: SCNNode) {
        if root.childNode(withName: "htIXOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaqueRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIXOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIXOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaqueRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXOStone(on root: SCNNode) {
        if root.childNode(withName: "htIXOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaqueRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXOSoil(on root: SCNNode) {
        if root.childNode(withName: "htIXOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPlaqueRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXOCloth(on root: SCNNode) {
        if root.childNode(withName: "htIXOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPlaqueRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXOBase(on root: SCNNode) {
        if root.childNode(withName: "htIXOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPlaqueRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXOShadow(on root: SCNNode) {
        if root.childNode(withName: "htIXOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPlaqueRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaqueRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
