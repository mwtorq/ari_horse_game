import SceneKit
import UIKit

/// Soft HT SoftChapsTowelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsTowelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIGSBlooms(on: root)
        addIGSStems(on: root)
        addIGSLeaves(on: root)
        addIGSBees(on: root)
        addIGSDew(on: root)
        addIGSGrass(on: root)
        addIGSButterfly(on: root)
        addIGSStone(on: root)
        addIGSSoil(on: root)
        addIGSCloth(on: root)
        addIGSBase(on: root)
        addIGSShadow(on: root)
        polishSoftChapsTowelMossCrestMaterials(on: root)
    }

    private static func addIGSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIGSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsTowelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGSStems(on root: SCNNode) {
        if root.childNode(withName: "htIGSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsTowelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIGSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsTowelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIGSBees(on root: SCNNode) {
        if root.childNode(withName: "htIGSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsTowelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGSDew(on root: SCNNode) {
        if root.childNode(withName: "htIGSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsTowelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIGSGrass(on root: SCNNode) {
        if root.childNode(withName: "htIGSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsTowelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIGSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIGSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsTowelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGSStone(on root: SCNNode) {
        if root.childNode(withName: "htIGSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsTowelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGSSoil(on root: SCNNode) {
        if root.childNode(withName: "htIGSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChapsTowelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGSCloth(on root: SCNNode) {
        if root.childNode(withName: "htIGSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChapsTowelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGSBase(on root: SCNNode) {
        if root.childNode(withName: "htIGSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChapsTowelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGSShadow(on root: SCNNode) {
        if root.childNode(withName: "htIGSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChapsTowelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsTowelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
