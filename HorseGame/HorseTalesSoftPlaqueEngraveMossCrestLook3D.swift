import SceneKit
import UIKit

/// Soft HT SoftPlaqueEngraveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaqueEngraveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIYIBlooms(on: root)
        addIYIStems(on: root)
        addIYILeaves(on: root)
        addIYIBees(on: root)
        addIYIDew(on: root)
        addIYIGrass(on: root)
        addIYIButterfly(on: root)
        addIYIStone(on: root)
        addIYISoil(on: root)
        addIYICloth(on: root)
        addIYIBase(on: root)
        addIYIShadow(on: root)
        polishSoftPlaqueEngraveMossCrestMaterials(on: root)
    }

    private static func addIYIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIYIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaqueEngraveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYIStems(on root: SCNNode) {
        if root.childNode(withName: "htIYIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaqueEngraveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYILeaves(on root: SCNNode) {
        if root.childNode(withName: "htIYILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaqueEngraveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIYIBees(on root: SCNNode) {
        if root.childNode(withName: "htIYIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaqueEngraveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYIDew(on root: SCNNode) {
        if root.childNode(withName: "htIYIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaqueEngraveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIYIGrass(on root: SCNNode) {
        if root.childNode(withName: "htIYIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaqueEngraveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIYIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIYIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaqueEngraveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYIStone(on root: SCNNode) {
        if root.childNode(withName: "htIYIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaqueEngraveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYISoil(on root: SCNNode) {
        if root.childNode(withName: "htIYISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPlaqueEngraveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYICloth(on root: SCNNode) {
        if root.childNode(withName: "htIYICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPlaqueEngraveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYIBase(on root: SCNNode) {
        if root.childNode(withName: "htIYIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPlaqueEngraveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYIShadow(on root: SCNNode) {
        if root.childNode(withName: "htIYIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPlaqueEngraveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaqueEngraveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
