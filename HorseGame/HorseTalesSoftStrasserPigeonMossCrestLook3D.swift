import SceneKit
import UIKit

/// Soft HT SoftStrasserPigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrasserPigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBQIBlooms(on: root)
        addBQIStems(on: root)
        addBQILeaves(on: root)
        addBQIBees(on: root)
        addBQIDew(on: root)
        addBQIGrass(on: root)
        addBQIButterfly(on: root)
        addBQIStone(on: root)
        addBQISoil(on: root)
        addBQICloth(on: root)
        addBQIBase(on: root)
        addBQIShadow(on: root)
        polishSoftStrasserPigeonMossCrestMaterials(on: root)
    }

    private static func addBQIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBQIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrasserPigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQIStems(on root: SCNNode) {
        if root.childNode(withName: "htBQIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrasserPigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQILeaves(on root: SCNNode) {
        if root.childNode(withName: "htBQILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrasserPigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBQIBees(on root: SCNNode) {
        if root.childNode(withName: "htBQIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrasserPigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQIDew(on root: SCNNode) {
        if root.childNode(withName: "htBQIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrasserPigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBQIGrass(on root: SCNNode) {
        if root.childNode(withName: "htBQIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrasserPigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBQIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBQIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrasserPigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQIStone(on root: SCNNode) {
        if root.childNode(withName: "htBQIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrasserPigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQISoil(on root: SCNNode) {
        if root.childNode(withName: "htBQISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStrasserPigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQICloth(on root: SCNNode) {
        if root.childNode(withName: "htBQICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStrasserPigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQIBase(on root: SCNNode) {
        if root.childNode(withName: "htBQIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStrasserPigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQIShadow(on root: SCNNode) {
        if root.childNode(withName: "htBQIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStrasserPigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrasserPigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
