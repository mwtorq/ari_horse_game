import SceneKit
import UIKit

/// Soft HT SoftPortugueseTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPortugueseTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBRPBlooms(on: root)
        addBRPStems(on: root)
        addBRPLeaves(on: root)
        addBRPBees(on: root)
        addBRPDew(on: root)
        addBRPGrass(on: root)
        addBRPButterfly(on: root)
        addBRPStone(on: root)
        addBRPSoil(on: root)
        addBRPCloth(on: root)
        addBRPBase(on: root)
        addBRPShadow(on: root)
        polishSoftPortugueseTumblerMossCrestMaterials(on: root)
    }

    private static func addBRPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBRPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRPBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPortugueseTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRPStems(on root: SCNNode) {
        if root.childNode(withName: "htBRPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRPStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPortugueseTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBRPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRPLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPortugueseTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBRPBees(on root: SCNNode) {
        if root.childNode(withName: "htBRPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRPBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPortugueseTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRPDew(on root: SCNNode) {
        if root.childNode(withName: "htBRPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRPDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPortugueseTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBRPGrass(on root: SCNNode) {
        if root.childNode(withName: "htBRPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRPGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPortugueseTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBRPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBRPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRPButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPortugueseTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRPStone(on root: SCNNode) {
        if root.childNode(withName: "htBRPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRPStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPortugueseTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRPSoil(on root: SCNNode) {
        if root.childNode(withName: "htBRPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRPSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPortugueseTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRPCloth(on root: SCNNode) {
        if root.childNode(withName: "htBRPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRPCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPortugueseTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRPBase(on root: SCNNode) {
        if root.childNode(withName: "htBRPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRPBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPortugueseTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRPShadow(on root: SCNNode) {
        if root.childNode(withName: "htBRPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRPShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPortugueseTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPortugueseTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
