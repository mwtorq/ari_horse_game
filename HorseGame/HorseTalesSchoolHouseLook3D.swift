import SceneKit
import UIKit

/// Soft HT schoolhouse accents at town plaza — bell, desks, slate, globe, lunch pails, flagpole.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSchoolHouseLook3D {

    static func applyAll(on root: SCNNode) {
        addBellTower(on: root)
        addDeskPair(on: root)
        addSlateBoard(on: root)
        addGlobe(on: root)
        addLunchPails(on: root)
        addFlagpole(on: root)
        addBookStack(on: root)
        addInkWell(on: root)
        addCoatHooks(on: root)
        addPlayBall(on: root)
        addHopscotch(on: root)
        addTeacherDesk(on: root)
        polishSchoolHouseMaterials(on: root)
    }

    private static func addBellTower(on root: SCNNode) {
        if root.childNode(withName: "htSchoolBell", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSchoolBell"
        let p = WorldCoords3D.place(.townPlaza)
        let bell = GeometryKit3D.schoolBellTower()
        bell.position = SCNVector3(p.x - 5.0, 0, p.z + 4.0)
        group.addChildNode(bell); root.addChildNode(group)
    }

    private static func addDeskPair(on root: SCNNode) {
        if root.childNode(withName: "htSchoolDesks", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSchoolDesks"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<3 {
            let desk = GeometryKit3D.schoolDesk(index: i)
            desk.position = SCNVector3(p.x - 4.0 + Float(i) * 1.0, 0, p.z + 5.0)
            group.addChildNode(desk)
        }
        root.addChildNode(group)
    }

    private static func addSlateBoard(on root: SCNNode) {
        if root.childNode(withName: "htSlateBoard", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlateBoard"
        let p = WorldCoords3D.place(.townPlaza)
        let board = GeometryKit3D.schoolSlateBoard()
        board.position = SCNVector3(p.x - 5.5, 1.3, p.z + 5.5)
        group.addChildNode(board); root.addChildNode(group)
    }

    private static func addGlobe(on root: SCNNode) {
        if root.childNode(withName: "htSchoolGlobe", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSchoolGlobe"
        let p = WorldCoords3D.place(.townPlaza)
        let globe = GeometryKit3D.schoolGlobe()
        globe.position = SCNVector3(p.x - 3.5, 0.9, p.z + 4.5)
        group.addChildNode(globe); root.addChildNode(group)
    }

    private static func addLunchPails(on root: SCNNode) {
        if root.childNode(withName: "htLunchPails", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLunchPails"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<4 {
            let pail = GeometryKit3D.lunchPail(index: i)
            pail.position = SCNVector3(p.x - 3.0 + Float(i) * 0.4, 0, p.z + 3.8)
            group.addChildNode(pail)
        }
        root.addChildNode(group)
    }

    private static func addFlagpole(on root: SCNNode) {
        if root.childNode(withName: "htSchoolFlag", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSchoolFlag"
        let p = WorldCoords3D.place(.townPlaza)
        let pole = GeometryKit3D.schoolFlagpole()
        pole.position = SCNVector3(p.x - 2.5, 0, p.z + 3.5)
        group.addChildNode(pole); root.addChildNode(group)
    }

    private static func addBookStack(on root: SCNNode) {
        if root.childNode(withName: "htSchoolBooks", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSchoolBooks"
        let p = WorldCoords3D.place(.townPlaza)
        let books = GeometryKit3D.schoolBookStack()
        books.position = SCNVector3(p.x - 4.5, 0.85, p.z + 4.8)
        group.addChildNode(books); root.addChildNode(group)
    }

    private static func addInkWell(on root: SCNNode) {
        if root.childNode(withName: "htInkWell", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInkWell"
        let p = WorldCoords3D.place(.townPlaza)
        let ink = GeometryKit3D.schoolInkWell()
        ink.position = SCNVector3(p.x - 4.2, 0.9, p.z + 5.0)
        group.addChildNode(ink); root.addChildNode(group)
    }

    private static func addCoatHooks(on root: SCNNode) {
        if root.childNode(withName: "htCoatHooks", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoatHooks"
        let p = WorldCoords3D.place(.townPlaza)
        let hooks = GeometryKit3D.schoolCoatHooks()
        hooks.position = SCNVector3(p.x - 6.0, 1.2, p.z + 4.5)
        group.addChildNode(hooks); root.addChildNode(group)
    }

    private static func addPlayBall(on root: SCNNode) {
        if root.childNode(withName: "htPlayBall", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlayBall"
        let p = WorldCoords3D.place(.townPlaza)
        let ball = GeometryKit3D.schoolPlayBall()
        ball.position = SCNVector3(p.x - 2.0, 0.12, p.z + 4.5)
        group.addChildNode(ball); root.addChildNode(group)
    }

    private static func addHopscotch(on root: SCNNode) {
        if root.childNode(withName: "htHopscotch", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHopscotch"
        let p = WorldCoords3D.place(.townPlaza)
        let hop = GeometryKit3D.schoolHopscotch()
        hop.position = SCNVector3(p.x - 3.5, 0.02, p.z + 6.5)
        group.addChildNode(hop); root.addChildNode(group)
    }

    private static func addTeacherDesk(on root: SCNNode) {
        if root.childNode(withName: "htTeacherDesk", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeacherDesk"
        let p = WorldCoords3D.place(.townPlaza)
        let desk = GeometryKit3D.teacherDesk()
        desk.position = SCNVector3(p.x - 5.0, 0, p.z + 5.8)
        group.addChildNode(desk); root.addChildNode(group)
    }

    private static func polishSchoolHouseMaterials(on root: SCNNode) {
        let names = [
            "htSchoolBell", "htSchoolDesks", "htSlateBoard", "htSchoolGlobe",
            "htLunchPails", "htSchoolFlag", "htSchoolBooks", "htInkWell",
            "htCoatHooks", "htPlayBall", "htHopscotch", "htTeacherDesk",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    mat.roughness.contents = NSNumber(value: 0.88)
                    mat.metalness.contents = NSNumber(value: 0.05)
                }
            }
        }
    }
}
