import SceneKit
import UIKit

/// Soft HT SoftEagleNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEagleNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJwqBlooms(on: root)
        addJwqStems(on: root)
        addJwqLeaves(on: root)
        addJwqBees(on: root)
        addJwqDew(on: root)
        addJwqGrass(on: root)
        addJwqButterfly(on: root)
        addJwqStone(on: root)
        addJwqSoil(on: root)
        addJwqCloth(on: root)
        addJwqBase(on: root)
        addJwqShadow(on: root)
        polishSoftEagleNestMossCrestMaterials(on: root)
    }

    private static func addJwqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJwqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwqBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softEagleNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJwqStems(on root: SCNNode) {
        if root.childNode(withName: "htJwqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwqStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softEagleNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJwqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJwqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwqLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softEagleNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJwqBees(on root: SCNNode) {
        if root.childNode(withName: "htJwqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwqBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softEagleNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJwqDew(on root: SCNNode) {
        if root.childNode(withName: "htJwqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwqDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softEagleNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJwqGrass(on root: SCNNode) {
        if root.childNode(withName: "htJwqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwqGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softEagleNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJwqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJwqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwqButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softEagleNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJwqStone(on root: SCNNode) {
        if root.childNode(withName: "htJwqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwqStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softEagleNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJwqSoil(on root: SCNNode) {
        if root.childNode(withName: "htJwqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwqSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEagleNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJwqCloth(on root: SCNNode) {
        if root.childNode(withName: "htJwqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwqCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEagleNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJwqBase(on root: SCNNode) {
        if root.childNode(withName: "htJwqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwqBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEagleNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJwqShadow(on root: SCNNode) {
        if root.childNode(withName: "htJwqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwqShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEagleNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEagleNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
